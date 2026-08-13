# frozen_string_literal: true

module WorkloadPaths
  class Path5347
    INDEX = 5347
    MODEL_OFFSETS = [51, 146, 158, 59, 122, 14, 123, 153, 174, 168, 25].freeze
    SALT = 66140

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
