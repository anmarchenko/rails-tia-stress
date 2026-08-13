# frozen_string_literal: true

module WorkloadPaths
  class Path6024
    INDEX = 6024
    MODEL_OFFSETS = [157, 39, 30, 63, 72, 128, 152, 23, 121, 192, 114].freeze
    SALT = 73888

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
