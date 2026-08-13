# frozen_string_literal: true

module WorkloadPaths
  class Path1644
    INDEX = 1644
    MODEL_OFFSETS = [55, 149, 159, 94, 76, 43].freeze
    SALT = 86207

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
