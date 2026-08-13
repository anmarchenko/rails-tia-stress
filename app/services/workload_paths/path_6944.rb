# frozen_string_literal: true

module WorkloadPaths
  class Path6944
    INDEX = 6944
    MODEL_OFFSETS = [197, 143, 80, 130, 121, 33, 35].freeze
    SALT = 15274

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
