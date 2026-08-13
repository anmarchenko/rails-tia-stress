# frozen_string_literal: true

module WorkloadPaths
  class Path4517
    INDEX = 4517
    MODEL_OFFSETS = [38, 32, 97, 135, 92, 175, 113, 161, 93, 116, 99].freeze
    SALT = 17718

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
