# frozen_string_literal: true

module WorkloadPaths
  class Path6761
    INDEX = 6761
    MODEL_OFFSETS = [160, 156, 114, 158, 167, 198, 162, 10, 79, 133, 67, 178].freeze
    SALT = 18882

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
