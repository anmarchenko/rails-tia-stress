# frozen_string_literal: true

module WorkloadPaths
  class Path1601
    INDEX = 1601
    MODEL_OFFSETS = [105, 36, 155, 17, 0].freeze
    SALT = 20097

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
