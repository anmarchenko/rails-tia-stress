# frozen_string_literal: true

module WorkloadPaths
  class Path1015
    INDEX = 1015
    MODEL_OFFSETS = [12, 69, 14, 145, 44, 30].freeze
    SALT = 71052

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
