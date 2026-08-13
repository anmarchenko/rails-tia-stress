# frozen_string_literal: true

module WorkloadPaths
  class Path5779
    INDEX = 5779
    MODEL_OFFSETS = [37, 3, 178].freeze
    SALT = 40776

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
