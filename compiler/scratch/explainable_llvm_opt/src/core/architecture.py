from abc import ABC, abstractmethod
from typing import Dict, Any, List, Optional
import pandas as pd

class FeatureExtractor(ABC):
    """
    Abstract base class for extracting features from LLVM IR or bitcode.
    """
    
    @abstractmethod
    def extract_features(self, target: Any) -> Dict[str, Any]:
        """
        Extract features from the given target (e.g., function, loop, module).
        
        Args:
            target: The code artifact to analyze (path, IR string, or object).
            
        Returns:
            Dictionary of feature names and values.
        """
        pass

class OptimizationPolicy(ABC):
    """
    Abstract base class for ML-based optimization policies.
    """
    
    @abstractmethod
    def train(self, features: pd.DataFrame, labels: pd.Series):
        """
        Train the underlying model.
        """
        pass

    @abstractmethod
    def predict(self, features: Dict[str, Any]) -> Dict[str, Any]:
        """
        Make an optimization decision.
        
        Returns:
            Dictionary containing:
            - 'decision': The binary or categorical decision.
            - 'confidence': Probability/Confidence score.
            - 'raw_output': Raw model output (optional).
        """
        pass
    
    @abstractmethod
    def name(self) -> str:
        """Name of this policy strategy."""
        pass

class ExplanationResult:
    """
    Data class to hold explanation results.
    """
    def __init__(self, 
                 decision: str, 
                 confidence: float, 
                 global_importance: Dict[str, float], 
                 local_importance: Dict[str, float],
                 reasoning: str,
                 security_impact: List[str]):
        self.decision = decision
        self.confidence = confidence
        self.global_importance = global_importance
        self.local_importance = local_importance
        self.reasoning = reasoning
        self.security_impact = security_impact

    def __str__(self):
        return (f"Decision: {self.decision} ({self.confidence:.2f})\n"
                f"Reasoning: {self.reasoning}\n"
                f"Security Notes: {', '.join(self.security_impact)}")
