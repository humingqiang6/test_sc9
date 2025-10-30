/**
 * Classe selada para representar diferentes estados
 */
sealed class StatusState {
    object Loading : StatusState()
    object Success : StatusState()
    object Error : StatusState()
    data class Data(val message: String) : StatusState()
}