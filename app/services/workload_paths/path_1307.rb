# frozen_string_literal: true

module WorkloadPaths
  class Path1307
    INDEX = 1307
    MODEL_OFFSETS = [199, 180, 148, 49, 2, 101, 196, 111, 22, 60, 44, 106].freeze
    SALT = 25654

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
