# frozen_string_literal: true

module WorkloadPaths
  class Path5569
    INDEX = 5569
    MODEL_OFFSETS = [168, 183, 31, 97].freeze
    SALT = 61363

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
