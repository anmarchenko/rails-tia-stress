# frozen_string_literal: true

module WorkloadPaths
  class Path6080
    INDEX = 6080
    MODEL_OFFSETS = [38, 182, 127, 94, 51, 110, 73, 167, 79].freeze
    SALT = 13824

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
