# frozen_string_literal: true

module WorkloadPaths
  class Path4459
    INDEX = 4459
    MODEL_OFFSETS = [183, 123, 107, 83, 58, 137, 33].freeze
    SALT = 45684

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
