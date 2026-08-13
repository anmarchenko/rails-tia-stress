# frozen_string_literal: true

module WorkloadPaths
  class Path5964
    INDEX = 5964
    MODEL_OFFSETS = [177, 21, 163, 166, 47, 129, 0, 139, 155, 113].freeze
    SALT = 81651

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
