# frozen_string_literal: true

module WorkloadPaths
  class Path6165
    INDEX = 6165
    MODEL_OFFSETS = [165, 131, 58, 117, 55, 166, 153, 164, 65, 28, 21, 1].freeze
    SALT = 51281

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
