/**
 * Classe selada que representa diferentes estados
 */
sealed class State {
    object Loading : State()
    data class Success(val data: String) : State()
    data class Error(val message: String) : State()
    object Idle : State()
}