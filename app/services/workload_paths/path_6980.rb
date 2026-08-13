# frozen_string_literal: true

module WorkloadPaths
  class Path6980
    INDEX = 6980
    MODEL_OFFSETS = [51, 103, 118, 176, 69, 113, 91, 179, 97, 66, 23, 88].freeze
    SALT = 76445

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
