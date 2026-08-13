# frozen_string_literal: true

module WorkloadPaths
  class Path2615
    INDEX = 2615
    MODEL_OFFSETS = [47, 147, 14, 134, 164, 143, 83, 178, 33].freeze
    SALT = 42099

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
