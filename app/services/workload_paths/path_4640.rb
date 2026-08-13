# frozen_string_literal: true

module WorkloadPaths
  class Path4640
    INDEX = 4640
    MODEL_OFFSETS = [39, 193, 179, 56, 38, 44, 79, 130, 173].freeze
    SALT = 16715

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
