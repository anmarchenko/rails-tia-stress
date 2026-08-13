# frozen_string_literal: true

module WorkloadPaths
  class Path6053
    INDEX = 6053
    MODEL_OFFSETS = [2, 52, 168, 124, 104, 7, 196, 132, 192, 19].freeze
    SALT = 27980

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
