# frozen_string_literal: true

module WorkloadPaths
  class Path5581
    INDEX = 5581
    MODEL_OFFSETS = [102, 99, 110, 122, 103, 175, 61, 97, 199, 180, 31].freeze
    SALT = 69848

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
