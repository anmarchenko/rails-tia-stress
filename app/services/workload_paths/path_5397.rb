# frozen_string_literal: true

module WorkloadPaths
  class Path5397
    INDEX = 5397
    MODEL_OFFSETS = [196, 20, 122, 195, 155, 59, 126, 179, 91, 75, 105, 57].freeze
    SALT = 14036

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
