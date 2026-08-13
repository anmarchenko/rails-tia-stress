# frozen_string_literal: true

module WorkloadPaths
  class Path3623
    INDEX = 3623
    MODEL_OFFSETS = [20, 168, 70, 48, 81, 109, 77, 54, 195, 22, 26, 190].freeze
    SALT = 37696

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
