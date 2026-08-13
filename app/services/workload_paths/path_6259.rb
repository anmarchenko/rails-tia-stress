# frozen_string_literal: true

module WorkloadPaths
  class Path6259
    INDEX = 6259
    MODEL_OFFSETS = [97, 58, 7, 175, 8, 190, 166, 67, 188, 172, 102, 88].freeze
    SALT = 63539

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
