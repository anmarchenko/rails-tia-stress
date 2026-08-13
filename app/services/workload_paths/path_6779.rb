# frozen_string_literal: true

module WorkloadPaths
  class Path6779
    INDEX = 6779
    MODEL_OFFSETS = [35, 199, 136, 8, 102, 135, 178, 71].freeze
    SALT = 17244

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
