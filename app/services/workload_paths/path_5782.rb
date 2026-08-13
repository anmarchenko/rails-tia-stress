# frozen_string_literal: true

module WorkloadPaths
  class Path5782
    INDEX = 5782
    MODEL_OFFSETS = [39, 106, 120, 108, 121, 88, 24, 56, 58, 181].freeze
    SALT = 21826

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
