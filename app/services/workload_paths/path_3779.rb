# frozen_string_literal: true

module WorkloadPaths
  class Path3779
    INDEX = 3779
    MODEL_OFFSETS = [148, 126, 121, 109, 178, 53, 61].freeze
    SALT = 56469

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
