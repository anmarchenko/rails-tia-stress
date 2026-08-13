# frozen_string_literal: true

module WorkloadPaths
  class Path3839
    INDEX = 3839
    MODEL_OFFSETS = [89, 185, 67, 199, 86, 38].freeze
    SALT = 75801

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
