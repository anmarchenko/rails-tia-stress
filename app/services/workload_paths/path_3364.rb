# frozen_string_literal: true

module WorkloadPaths
  class Path3364
    INDEX = 3364
    MODEL_OFFSETS = [150, 73, 7, 27, 198, 119, 163, 156, 123].freeze
    SALT = 44958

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
