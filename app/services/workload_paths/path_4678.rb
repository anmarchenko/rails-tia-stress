# frozen_string_literal: true

module WorkloadPaths
  class Path4678
    INDEX = 4678
    MODEL_OFFSETS = [75, 38, 126, 11, 145, 22, 141, 77, 21, 84, 78, 85].freeze
    SALT = 55233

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
