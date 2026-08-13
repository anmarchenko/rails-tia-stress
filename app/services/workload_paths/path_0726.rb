# frozen_string_literal: true

module WorkloadPaths
  class Path0726
    INDEX = 726
    MODEL_OFFSETS = [125, 86, 167, 33, 92, 130].freeze
    SALT = 45060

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
