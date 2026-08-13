# frozen_string_literal: true

module WorkloadPaths
  class Path0789
    INDEX = 789
    MODEL_OFFSETS = [127, 17, 188, 174, 163, 9, 137, 55, 101, 26].freeze
    SALT = 48817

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
