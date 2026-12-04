#pragma once

typedef struct nodre {
	void* data;
	struct Node* next;
	struct Node* prev;

} Node ;

typedef struct {
	Node* head;
	Node* tail;
	int size;
}list;

struct list* createList();