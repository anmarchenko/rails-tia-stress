# frozen_string_literal: true

module WorkloadPaths
  class Path6780
    INDEX = 6780
    MODEL_OFFSETS = [96, 125, 27, 13, 39, 122, 179, 91, 35].freeze
    SALT = 83532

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
