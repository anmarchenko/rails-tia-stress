# frozen_string_literal: true

module WorkloadPaths
  class Path6656
    INDEX = 6656
    MODEL_OFFSETS = [30, 172, 43, 161, 159, 55, 104, 188, 103, 75, 15, 174].freeze
    SALT = 38378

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
