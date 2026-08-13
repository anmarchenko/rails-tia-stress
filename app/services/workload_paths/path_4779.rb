# frozen_string_literal: true

module WorkloadPaths
  class Path4779
    INDEX = 4779
    MODEL_OFFSETS = [110, 164, 178, 56, 151, 137, 198, 165, 29].freeze
    SALT = 93696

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
