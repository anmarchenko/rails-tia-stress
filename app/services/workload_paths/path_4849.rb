# frozen_string_literal: true

module WorkloadPaths
  class Path4849
    INDEX = 4849
    MODEL_OFFSETS = [139, 180, 102, 67, 35, 38, 75, 48, 188, 158, 16, 152].freeze
    SALT = 66346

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
