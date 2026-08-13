# frozen_string_literal: true

module WorkloadPaths
  class Path4469
    INDEX = 4469
    MODEL_OFFSETS = [69, 173, 164, 158, 138, 100, 46, 68, 90, 0, 179, 5].freeze
    SALT = 43371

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
