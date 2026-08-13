# frozen_string_literal: true

module WorkloadPaths
  class Path6832
    INDEX = 6832
    MODEL_OFFSETS = [171, 46, 87, 7, 59, 128, 144, 12, 26, 159, 31].freeze
    SALT = 55804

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
