# frozen_string_literal: true

module WorkloadPaths
  class Path0090
    INDEX = 90
    MODEL_OFFSETS = [113, 89, 16, 159, 107, 170, 22].freeze
    SALT = 74554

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
