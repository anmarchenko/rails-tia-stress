# frozen_string_literal: true

module WorkloadPaths
  class Path6362
    INDEX = 6362
    MODEL_OFFSETS = [159, 91, 162, 13, 174, 161, 152, 135, 66].freeze
    SALT = 62012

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
