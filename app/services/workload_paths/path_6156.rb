# frozen_string_literal: true

module WorkloadPaths
  class Path6156
    INDEX = 6156
    MODEL_OFFSETS = [185, 140, 166, 125, 44, 155, 148, 154, 3, 198].freeze
    SALT = 63994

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
