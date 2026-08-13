# frozen_string_literal: true

module WorkloadPaths
  class Path6189
    INDEX = 6189
    MODEL_OFFSETS = [133, 61, 188, 31, 74, 173, 6, 8, 69, 65].freeze
    SALT = 94151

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
