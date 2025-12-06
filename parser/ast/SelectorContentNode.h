#ifndef OBERON0C_SELECTORCONTENTNODE_H
#define OBERON0C_SELECTORCONTENTNODE_H

#include "Node.h"
#include <memory>
#include <vector>

using std::string;
using std::unique_ptr;
using std::vector;

class ExpressionNode;

class SelectorContentNode final : public Node {
public:
  SelectorContentNode(const FilePos &pos)
      : Node(NodeType::selector_content, pos) {}
  ~SelectorContentNode() override = default;

  void accept(NodeVisitor &visitor) override {};
  void print(std::ostream &stream) const override {};

  string ident;
  unique_ptr<ExpressionNode> expression;
};

#endif // !OBERON0C_SELECTORCONTENTNODE_H
