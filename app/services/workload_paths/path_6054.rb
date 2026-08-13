# frozen_string_literal: true

module WorkloadPaths
  class Path6054
    INDEX = 6054
    MODEL_OFFSETS = [90, 46, 53, 64, 75, 26].freeze
    SALT = 73514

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
