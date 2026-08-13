# frozen_string_literal: true

module WorkloadPaths
  class Path2376
    INDEX = 2376
    MODEL_OFFSETS = [98, 81, 67, 126, 69, 192, 175, 80].freeze
    SALT = 94781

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
