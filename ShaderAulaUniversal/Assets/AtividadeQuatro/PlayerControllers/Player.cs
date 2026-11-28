using UnityEngine;
using UnityEngine.InputSystem;

public class Player : MonoBehaviour
{
    [SerializeField] Material heatVision;

    [SerializeField] bool viewEnemys = false;

    Vector2 move;

    Vector3 moviment;

    [SerializeField] GameObject player;

    CharacterController Cc;

    Camera cam;

    float speed = 5, speedRot = 2;

    void Start()
    {
        Cc = player.GetComponent<CharacterController>();

        cam = Camera.main;
    }

    void Update()
    {
        moviment.y += -9.8f * Time.deltaTime;

        moviment.z = move.y * speed;

        Cc.Move(((transform.forward * moviment.z) + (transform.up * moviment.y)) * speed * Time.deltaTime);

        transform.Rotate(0, move.x * speed * 2 * Time.deltaTime, 0);
    }

    public void Interaction(InputAction.CallbackContext value)
    {
        if(!value.performed)
        {
            return;
        }

        Debug.Log("Trocou");

        if(value.ReadValue<float>() >= 0.5f)
        {
            if (!viewEnemys)
            {
                viewEnemys = true;

                heatVision.SetFloat("_View", 0);
            }
            else
            {
                viewEnemys = false;

                heatVision.SetFloat("_View", 1);
            }
        }
    }

    public void Move(InputAction.CallbackContext value)
    {
        move = value.ReadValue<Vector2>();
    }
}
