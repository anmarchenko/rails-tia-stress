# frozen_string_literal: true

module WorkloadPaths
  class Path1971
    INDEX = 1971
    MODEL_OFFSETS = [93, 16, 138, 170, 129, 96, 150, 141, 176, 94, 188].freeze
    SALT = 15582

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
