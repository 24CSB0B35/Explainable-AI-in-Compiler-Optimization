import shap
import lime
import lime.lime_tabular
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import os
from typing import Dict, Any, List, Optional
from core.architecture import ExplanationResult

class Explainer:
    def __init__(self, policy):
        self.policy = policy
        self.shap_explainer = None
        self.lime_explainer = None
        self.feature_names = None
        
    def prepare_explainer(self, background_data: pd.DataFrame):
        """
        Initialize SHAP and LIME explainers with background data.
        """
        self.feature_names = background_data.columns.tolist()
        
        # 1. SHAP initialization
        if self.policy.model_type == 'logistic':
             self.shap_explainer = shap.LinearExplainer(self.policy.model, background_data)
        elif self.policy.model_type == 'forest':
             self.shap_explainer = shap.TreeExplainer(self.policy.model)
        else:
            self.shap_explainer = shap.KernelExplainer(self.policy.model.predict_proba, background_data)
            
        # 2. LIME initialization
        self.lime_explainer = lime.lime_tabular.LimeTabularExplainer(
            background_data.values,
            feature_names=self.feature_names,
            class_names=['NoInline', 'Inline'],
            mode='classification'
        )
            
    def explain(self, func_name: str, features: pd.Series, decision: str, security_notes: List[str] = None) -> str:
        """
        Generate a multi-method local explanation (SHAP + LIME) and return NLG.
        """
        # Ensure DataFrame for tools
        X_df = pd.DataFrame([features])
        if self.policy.feature_names:
            X_df = X_df[self.policy.feature_names]
            
        # 1. SHAP Local Values
        shap_vals_all = self.shap_explainer(X_df)
        shap_vals = shap_vals_all.values[0]
        if len(shap_vals.shape) > 1:
             shap_vals = shap_vals[:, 1] # Target class 1 (Inline)
             
        shap_importance = dict(zip(self.feature_names, shap_vals))
        
        # 2. LIME Local Values
        # LIME expects a predict_proba function that handles numpy arrays
        def custom_predict_proba(x):
            temp_df = pd.DataFrame(x, columns=self.feature_names)
            _, probas = self.policy.predict(temp_df)
            # Reconstruct (N, 2) array for LIME
            return np.vstack([1 - probas, probas]).T

        lime_exp = self.lime_explainer.explain_instance(
            features.values, 
            custom_predict_proba,
            num_features=5
        )
        lime_importance = {feat: val for feat, val in lime_exp.as_list()}
        
        # 3. Generate NLG
        nlg = self._generate_nlg(decision, shap_importance, features)
        
        return nlg

    def get_global_importance(self, data: pd.DataFrame) -> Dict[str, float]:
        """
        Compute global feature importance using SHAP mean absolute values.
        """
        if self.shap_explainer is None:
            self.prepare_explainer(data)
            
        shap_values = self.shap_explainer(data)
        vals = shap_values.values
        
        # If (N, Features, Classes), take class 1
        if len(vals.shape) > 2:
            vals = vals[:, :, 1]
            
        mean_abs_shap = np.abs(vals).mean(axis=0)
        global_importance = dict(zip(self.feature_names, mean_abs_shap))
        
        # Sort by importance
        return dict(sorted(global_importance.items(), key=lambda x: x[1], reverse=True))

    def plot_global_importance(self, data: pd.DataFrame, output_path: str):
        """
        Generate and save a bar plot of global feature importance.
        """
        importance = self.get_global_importance(data)
        
        plt.figure(figsize=(10, 6))
        plt.barh(list(importance.keys())[::-1], list(importance.values())[::-1], color='skyblue')
        plt.xlabel("Mean |SHAP Value| (Impact on Model Output)")
        plt.title("Global Feature Importance (SHAP)")
        plt.tight_layout()
        plt.savefig(output_path)
        plt.close()

    def _generate_nlg(self, decision: str, importance: Dict[str, float], features: pd.Series) -> str:
        # Sort features by absolute contribution
        sorted_feats = sorted(importance.items(), key=lambda x: abs(x[1]), reverse=True)
        
        # Threshold for mentioning
        significant_feats = [x for x in sorted_feats if abs(x[1]) > 0.01]
        
        # Separate pros and cons
        pros = [] # Supports decision
        cons = [] # Opposes decision
        
        target_sign = 1 if decision == "Inline" else -1
        
        # Special Case: Entry Function Hard Constraint
        is_entry = features.get('is_entry_function', 0) == 1
        if is_entry and decision == "NoInline":
            return f"Function was not inlined mainly because it is the program entry point (is_entry_function = 1), which strongly opposes inlining despite other factors."

        for feat, val in significant_feats:
            impact = f"{feat} ({val:+.2f})"
            # If inlining and val > 0, it's pro. If val < 0, it's con.
            # If NoInline (target -1) and val < 0, it's pro (supports NoInline).
            if (val * target_sign) > 0:
                pros.append(impact)
            else:
                cons.append(impact)
                
        # Construct sentence
        verb = "inlined" if decision == "Inline" else "not inlined"
        reason = f"Function was {verb} mainly due to "
        
        if pros:
            reason += ", ".join(pros[:3])
        else:
            reason += "generic policy default"
            
        if cons:
            reason += f". However, {', '.join(cons[:2])} opposed this."
        else:
            reason += "."
            
        return reason
