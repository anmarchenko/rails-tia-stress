# frozen_string_literal: true

module WorkloadPaths
  class Path4781
    INDEX = 4781
    MODEL_OFFSETS = [41, 114, 187, 180, 144, 28, 117, 181, 154, 16, 47, 155].freeze
    SALT = 11913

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
