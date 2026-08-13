# frozen_string_literal: true

module WorkloadPaths
  class Path6616
    INDEX = 6616
    MODEL_OFFSETS = [20, 116, 7, 137, 124, 177, 106, 102, 15, 115, 86, 10].freeze
    SALT = 86294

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
