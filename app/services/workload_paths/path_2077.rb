# frozen_string_literal: true

module WorkloadPaths
  class Path2077
    INDEX = 2077
    MODEL_OFFSETS = [74, 198, 9, 76, 3, 128, 133, 104].freeze
    SALT = 58366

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
