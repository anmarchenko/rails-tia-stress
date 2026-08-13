# frozen_string_literal: true

module WorkloadPaths
  class Path1615
    INDEX = 1615
    MODEL_OFFSETS = [46, 142, 81, 189, 119, 14].freeze
    SALT = 30282

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
