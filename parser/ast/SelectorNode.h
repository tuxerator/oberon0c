#ifndef OBERON0C_SELECTORNODE_H
#define OBERON0C_SELECTORNODE_H

#include "Node.h"
#include "SelectorContentNode.h"
#include <memory>
#include <vector>

using std::string;
using std::unique_ptr;
using std::vector;

class ExpressionNode;

class SelectorNode final : public Node {
public:
  SelectorNode(const FilePos &pos) : Node(NodeType::selector, pos) {}
  ~SelectorNode() override = default;

  void accept(NodeVisitor &visitor) override {};
  void print(std::ostream &stream) const override {};

  vector<unique_ptr<SelectorContentNode>> contents;
};

#endif // !OBERON0C_SELECTORNODE_H
