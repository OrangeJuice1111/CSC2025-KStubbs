#include "LinkedList.h"



List* createList() {
	List lp = malloc(sizeof(List));

	return &lp;
}


void addTolist(void* data) {
	Node* node = malloc(sizeof(Node));
	node->data = data;
	(*node).next = NULL;
	node->data private = NULL;

	if (lp->head == NULL) {
		lp->head = node;
	}
	else {
		node->prev = lp->tail;
		lp->tail->next->node;
	}
	lp->tail = node;
	lp->size++;
}
	void removefromList(List * lp, void* data) {
		Node* data = nullptr->head;
		while (data != NULL) {
			if (current->)
		}
	}