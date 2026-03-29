from core.architecture import OptimizationPolicy
from typing import Dict, Any, Tuple
import pandas as pd
import numpy as np
from sklearn.linear_model import LogisticRegression
from sklearn.ensemble import RandomForestClassifier
import pickle
import os

class InliningPolicy(OptimizationPolicy):
    def __init__(self, model_type='logistic'):
        self.model_type = model_type
        if model_type == 'logistic':
            self.model = LogisticRegression(class_weight='balanced')
        elif model_type == 'forest':
            self.model = RandomForestClassifier(n_estimators=100)
        else:
            raise ValueError("Unknown model type")
        
        self.is_trained = False
        self.feature_names = None

    def name(self) -> str:
        return f"InliningPolicy_{self.model_type}"

    def train(self, features: pd.DataFrame, labels: pd.Series):
        self.feature_names = features.columns.tolist()
        self.model.fit(features, labels)
        self.is_trained = True

    def predict(self, features: pd.DataFrame) -> Tuple[np.ndarray, np.ndarray]:
        if not self.is_trained:
             # Heuristic fallback if not trained (should generally not happen in demo)
             # Return dummy arrays matching length
             n = len(features)
             return np.ones(n, dtype=int), np.ones(n, dtype=float)

        # 1. Model Prediction
        proba = self.model.predict_proba(features)[:, 1] # P(Inline)
        pred = (proba > 0.5).astype(int)
        
        # 2. Apply Hard Constraints
        if 'is_entry_function' in features.columns:
            # Vectorized update
            # Set pred to 0 where is_entry_function == 1
            entry_mask = (features['is_entry_function'] == 1)
            pred[entry_mask] = 0
            # Force probability to 0.0 or closely 0.0
            proba[entry_mask] = 0.0
            
        return pred, proba

    def _heuristic_predict(self, features: Dict[str, Any]) -> Dict[str, Any]:
        # Simple size heuristic
        should_inline = features.get('inst_count', 100) < 50
        return {
            'decision': 'Inline' if should_inline else 'NoInline',
            'confidence': 1.0,
            'reason': 'Heuristic: Size < 50',
            'raw_output': 1.0 if should_inline else 0.0
        }
        
    def save(self, path: str):
        with open(path, 'wb') as f:
            pickle.dump((self.model, self.feature_names), f)
            
    def load(self, path: str):
        with open(path, 'rb') as f:
            self.model, self.feature_names = pickle.load(f)
        self.is_trained = True
