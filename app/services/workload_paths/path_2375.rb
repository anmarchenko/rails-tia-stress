# frozen_string_literal: true

module WorkloadPaths
  class Path2375
    INDEX = 2375
    MODEL_OFFSETS = [97, 37, 154, 24, 174, 21, 112, 57, 100].freeze
    SALT = 54636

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
