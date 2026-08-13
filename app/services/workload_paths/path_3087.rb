# frozen_string_literal: true

module WorkloadPaths
  class Path3087
    INDEX = 3087
    MODEL_OFFSETS = [86, 0, 77, 129, 140, 173, 113, 147, 146, 27, 164, 99].freeze
    SALT = 49431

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
